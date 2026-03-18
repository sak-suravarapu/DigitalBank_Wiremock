package com.digitalbank.wiremock;

import com.github.tomakehurst.wiremock.WireMockServer;
import com.github.tomakehurst.wiremock.core.WireMockConfiguration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import static com.github.tomakehurst.wiremock.client.WireMock.*;

/**
 * WireMock server for DigitalBank API mocking
 */
public class MockServer {
    
    private static final Logger logger = LoggerFactory.getLogger(MockServer.class);
    private static final int DEFAULT_PORT = 8080;
    
    public static void main(String[] args) {
        int port = args.length > 0 ? Integer.parseInt(args[0]) : DEFAULT_PORT;
        
        WireMockServer wireMockServer = new WireMockServer(
            WireMockConfiguration.options()
                .port(port)
                .usingFilesUnderDirectory("src/main/resources")
                .globalTemplating(true)
        );
        
        wireMockServer.start();
        logger.info("WireMock server started on port: {}", port);
        logger.info("Admin UI: http://localhost:{}/__admin", port);
        
        // Register shutdown hook
        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            logger.info("Shutting down WireMock server...");
            wireMockServer.stop();
        }));
        
        // Keep the server running
        try {
            Thread.currentThread().join();
        } catch (InterruptedException e) {
            logger.error("Server interrupted", e);
            Thread.currentThread().interrupt();
        }
    }
}
