

const searchBtn = document.getElementById("searchBtn");
const message = document.getElementById("message");

searchBtn.addEventListener("click", async function () {

    const customerId = document.getElementById("customerId").value;

    // Clear previous customer information
    document.querySelectorAll("input[readonly]").forEach(input => {
        input.value = "";
    });

    // Validate customer ID
    if (!customerId || !Number.isInteger(Number(customerId)) ||
        Number(customerId) < 1) {
        message.textContent = "Please enter a valid customer ID.";
        message.className = "error";
        return;
    }

    message.textContent = "Searching for customer...";
    message.className = "";
    searchBtn.disabled = true;

    try {

        // Send GET request to the CRM API
        const response = await fetch(
            `https://jsonplaceholder.typicode.com/users/${customerId}`
        );

        // Handle customer not found
        if (response.status === 404) {
            message.textContent =
                "This customer does not exist in our database.";
            message.className = "error";
            return;
        }

        if (!response.ok) {
            throw new Error("API request failed");
        }

        // Convert API response into a JavaScript object
        const customer = await response.json();

        // Map CRM data to application fields
        document.getElementById("customerName").value = customer.name;
        document.getElementById("email").value = customer.email;
        document.getElementById("phone").value = customer.phone;
        document.getElementById("street").value = customer.address.street;
        document.getElementById("city").value = customer.address.city;
        document.getElementById("zipcode").value = customer.address.zipcode;

        message.textContent = "Customer successfully retrieved.";
        message.className = "success";

    } catch (error) {

        message.textContent =
            "Unable to retrieve customer information. Please try again.";
        message.className = "error";

    } finally {
        searchBtn.disabled = false;
    }
});
