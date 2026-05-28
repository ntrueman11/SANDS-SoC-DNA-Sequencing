import socket
import os
import time

def main():

    ZCU_IP = "192.168.1.10"
    PORT = 5001
    FASTQ_DIR = r".\FastQ files" 
    READ_LIMIT = 1000 

    print(f"--- SANDS Host Streamer ---")
    
    if not os.path.exists(FASTQ_DIR):
        print(f"Error: Folder '{FASTQ_DIR}' not found.")
        return

    try:
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            print(f"Connecting to ZCU102 at {ZCU_IP}:{PORT}...")
            s.connect((ZCU_IP, PORT))
            print("Connected!")

            read_count = 0
            
            for root, dirs, files in os.walk(FASTQ_DIR):
                for file in files:
                    if file.lower().endswith(".fastq") and read_count < READ_LIMIT:
                        file_path = os.path.join(root, file)
                        
                        with open(file_path, 'r') as f:
                            for i, line in enumerate(f):
                                if read_count >= READ_LIMIT: break
                                
                                if i % 4 == 1:
                                    seq = line.strip().upper().replace('N', 'A')
                                    
                                    if seq:
                                        #  Send the sequence
                                        s.sendall((seq + "\n").encode())
                                        
                                        ack = s.recv(1024).decode()
                                        
                                        read_count += 1
                                        if read_count % 100 == 0:
                                            print(f"Progress: {read_count}/{READ_LIMIT} reads queued...")


            print("Sending 'GO' command...")
            s.sendall("GO\n".encode())
            
            print("\n--- RESULTS FROM HARDWARE ---")
            while True:
                data = s.recv(4096).decode()
                if not data: break
                print(data, end='')
                if "BATCH_COMPLETE" in data: break

    except Exception as e:
        print(f"An unexpected error occurred: {e}")

if __name__ == "__main__":
    main()