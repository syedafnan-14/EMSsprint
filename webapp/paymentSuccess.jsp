<html>
<head>
<title>Payment Success</title>
<style>
    body { font-family: Arial; text-align: center; background: #f8f9fa; }
    h2 { color: green; }
    button { background: #4B0082; color: white; padding: 10px; border: none; cursor: pointer; }
</style>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script>
function downloadInvoice() {
    const { jsPDF } = window.jspdf;
    const doc = new jsPDF();
    doc.text("Electricity Bill Payment Receipt", 20, 20);
    doc.text("Payment ID: ${paymentId}", 20, 40);
    doc.text("Status: SUCCESS", 20, 50);
    doc.save("Invoice.pdf");
}
</script>
</head>
<body>
<h2>Payment Successful!</h2>
<p>Your payment has been processed successfully.</p>
<button onclick="downloadInvoice()">Download Invoice</button>
</body>
</html>
