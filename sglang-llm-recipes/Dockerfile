FROM lmsysorg/sglang:latest

# Install any additional dependencies if needed
# Combine RUN commands to reduce layers and avoid redundant installations
# Copy our env→CLI entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Expose the API port (Salad Container Gateway will forward to this)
EXPOSE 8000

ENTRYPOINT ["/entrypoint.sh"]