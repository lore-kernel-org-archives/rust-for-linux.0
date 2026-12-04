Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380282;
	b=K7g99yzF61yUP1IKOfsWVSniBRDPrxWqj4YKHb5dawQ7wF/EF7+VeimrvVkIyb7uUPsB
	 EHMCOeQENqEAPVmn4ExK7/T+z9YJ25vg/7ZG13EWwNxgW3uecgQvq6Q08c7TtZHHXgIm+
	 dtAyeo0/1uMNou1HSf3bzghsA4CgCxCwPEH0GwcHOIUlYsWkchcV0rmPVrH/jANN5Dupf
	 JS0QO7w4dUQIgvBmn5Pnyu3WNbRmgWdHmZw6OHCmMTWVU800TajM6/kH9W2IM5HGxGX2k
	 BaM3z/2i14Xsttd7hdyAUFvkUf+6LJielLFsSBevWDFGqi/38nNQQ3I+gVO56J2Wacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KN0VRRK9DalwYaPysSUjBNQVZno+UiLgTG1lUEBT7gk=;
	b=s6v+f+XwhydLbn5iFls82a/4n8kyI5ItSxO5BMyis5GHTrkFXUAXXGQBvGzBQUJpj8LL
	 gTs9nZRM1mu7FhTA9Ze/UQaOMi5EuLx4AghrRdi5khIZZVr5OE+XJE9T3uRiXwf0jyTDO
	 ND9DBZvTM5wD4vtX1ZmBz+MAOlQNgldHvSzrtormpzJbKZKU7gp8k5tqZWBb5lnFOcfic
	 wBGhY4GH32WOPdHBt/PVXjI2NosWFzS6BwMI1SzV5fsBqTXYLyLQhR+YsrupsNP91XMDZ
	 b7/yGA+JFoXYh4cHzEp/rCBSaMtRCc/+r36D3M6QFfKsyp+CuhZEhI0duN+ws8EfICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=VKxW1ODb;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A30606A32C
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 10:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=VKxW1ODb
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so838033c88.1
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 02:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380280; x=1796985080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KN0VRRK9DalwYaPysSUjBNQVZno+UiLgTG1lUEBT7gk=;
        b=VKxW1ODbDwv4l/Cf/goHN1nKj0QY+7cIoLKDRXWmVv3QFohV0gv/qZ3R94X3ocqai/
         ulf1biWqIsW76wyGIs/kbCN7ZbHQ9SZB9b4UtXGs5fVYpFA+0VCM8zPOb+0huj1kQ5hP
         UKtkqKPAdQ1eIxoCvchRxkoidNgox3jtLEqq4pqk8paweTlUNRUZWXrrUzni1Z0ckx2U
         MzSJzszZPwpJBKaNKEWER4iI8tZufmDMGb5Jg3J9m358ub6qMWUi+wJzPw/gzBiCyxGl
         TThdsUALyvqHRjgUTafR1Ag2eRDMjQ9XvTEPPGvOoluQbn4JCmRUVQ0I8gDKdsjGsBC4
         uI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380280; x=1796985080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KN0VRRK9DalwYaPysSUjBNQVZno+UiLgTG1lUEBT7gk=;
        b=uCtDKZ3NlG2F7kmVxLbOqhKsRdtqNpKh6pf5wBTv0SCTfYJXv8Z3e8zmnnQkgzGF3S
         LQuOgOaQ6cVeYRia5PKD2qO1XJ6oC6AjN4J0i0vTVTeEbotJRFMrLBQees5cJXboy87C
         WpnEWK1yv4vBFWG2kZ8imhim5n6n1cx3NtX0O/fIdLSS3ypfYaxpID/P3RCJ8fonyt66
         xjsMj0oIXUZiSML1g9EhLQeObMwBZpEYUYMdldlnIrdKq/MsMamwVN4prxUWRUrIQ9Eu
         IDJikMrNiywsdPrhWJD3AZtKstoV/SLFPAs/IKPih5f/mQRFmcJ4hJQC9sZ1i7wppiX6
         s/Lw==
X-Forwarded-Encrypted: i=1; AL+hErEJzvSkbgrvBm/B9EZimdM+YAUqGsjpeIyQy0tZhWILSm1oxRwRYBtPRqd7/bhFsLkJ9T3o1DHmcNXbgGT8BA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ClXhBZwpsFFBoqRmQw+1xP8k2o+g56yuUutv8VGi885IUKg+8
	jaXJYN6OvJeJXYib3KolhDa+MIhOEwvq3adWqHssLfOxOgWy/121JTey3f3EtIvrkg==
X-Gm-Gg: AZFdTZd/NBtgq/TSivxof6hSLlkwwMYmU1CyxcQnJcSVVdz8VO8aGT7MzJXsGySnEzi
	osEnRqjFcENompOs+x2Q3EN0GQoCvYCIX4wMa2ieKkYzcFnKsWe//UtnZUjqrx52I84GhZvrEhn
	NiR03ctucJR+UmS5ftlFRMsPfkSKcguE/PFogH84SQWCn9IMwsRyMciie4I2naGk1DFB/HqTdww
	9qEmW0zyHEuahg27LsQ8xxN9ryGHZp0Yy6uDOt1br9suboEx23g1USO6HVzsdMxNwGG3YEXkQ8F
	7Pp7mRQXJm7eoKt6YZ8VeANP2JJopFyiJeVzjZivtylUZvT88ZwZ8Ie2j6BoDAm/ZJyrJTIPlGw
	HReTo/GO/8l6rdAakaa/T8wJAjolEXkie5QDwJiqNqi11eMOLsSsHTxzym/TMyhwHM8nyIwiapL
	bU5Q+Pvx0Y+gOZVXvbK1NHjQ2Q8SUIXEI3fW3cFAFoYku4ZEvkYp9muSlYy7xfUxxV4hl1EqV5Z
	iY8Z/zugWRW6PIhfDK7wkQhKGlYz0nCLUQvMWRruNeXY7pMp7aQkze3JJPGBxVaNv2BwjLAOBpW
	xfygIGFPG+PC2VAbY+Ap2TW02+nBUvhEQqYwpHND
X-Received: by 2002:a05:693c:65d9:b0:387:4455:b38b with SMTP id 5a478bee46e88-38752194207mr1443014eec.24.1796380280341;
        Fri, 04 Dec 2026 02:31:20 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:20 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:46 +0530
Subject: [PATCH v6 1/9] greybus: operation: keep request active across
 message_send
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-1-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7213; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=opY7LrdvGiVDayifQtXgBozEr6oZIaPDGgoZ4pTDnMA=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZhSw3CNZJ8QBA2HVq5iZsevd1YeA7ak/ShR
 hXK3VoU8z+JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dNnYD/49erpwro1qw4moZn0UyfYelIkFA+9y6zF3rc7Vc/94PVSx/WV+EehVfcDL0tn6leOpHxb
 9GpWKzKwszu2T17QtWvUnq42By1y4Q+uKVMnDMOzdl6W6I4uGuTO9k1GiVhZJMZ7eok1GE9VvoA
 RbTKt8g/6veAQ3DAUvVVO8U6pfdNv2lsHl4mtc4kUUK2I0uSPtG7cmWKzzDIudh7WiCL6l1+nCS
 ky24EaXStJ6cYjjKB+zuIoPijVoh09S/ylb6Ah2793WKViB392VuyIS6KqfxuHd4GFt2si5cvem
 n9x7oTto9W81+Buy33ObeTtZYzxckxIrlR6+o6YM3ewgZM7wShNXsUccPndSZ8zq2do1OouieeD
 64jJ0SGFt4EaxLiJ3ZLfHNsugBxkqxmYPNTt0yPqtvUGnuOLE5rJMfFR7/l+b9gaS2vYnL13UZx
 NrW1+nBzmUQxFJFoK+XVbXQso1NB1IN/0NFmGDw6PwJtoPfSZjO//bzlvF990zPzHQovYxFarVI
 2MjH9TfVQpsDm5agVLkDh8Ii9Y7um2HySfwcR7Lhv4NSJ0PIIhQ3VmUCPQau9fcdylqv7Unl6cP
 YmAeqXzi64l6LSgt5av2rOBMeMo0iAHUguwPX4NRfkxKxtHdg3IrHQ8IJr/eAso4kYZzRbvde0F
 rsMHhRDD2Y6/xLg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

gb_operation_request_send() takes a single active count, and completion
drops it. This would be fine normally, but in case of cancellation (in
gb_softsvc context, this would happen in module_removed), completion
(gb_operation_work), can drop the active count, while message_send is
running.
The core does call message_cancel before dropping the active count,
but in most normal circumstances, cancelling an operation that is
already writing over a protocol (UART) is not really possible. So we
are only left with making the core wait for the said write to complete
instead of making active count 0 while message_send is in progress.
The patch takes a second reference and active count before the send
and drop them once it returns. If the connection starts tearing down
between the two calls, return 0 and let the cancel complete the
operation.
Since it took at least me a while to truely understand what the initial
sashiko-bot report meant, here is an example:
       Thread A                     Thread B + worker                  active
       ------------------------     ------------------------------     ------
  1    get_active()                                                      1
  2    gb_message_send()
  3      GbNode::write() ...
  4      ... blocked                state = DISCONNECTING
  5      ... blocked                gb_operation_cancel()
  6      ... blocked                  result_set(-ESHUTDOWN)
  7      ... blocked                  queue_work(completion)
  8      ... blocked                  wait_event(!active)  [sleeps]
  9      ... blocked                [worker] gb_operation_work()
 10      ... blocked                [worker]   put_active()   [:292]     0
 11      ... blocked                  wait_event wakes, returns       <- too early
 12      ... blocked                gb_module_del() returns
 13      ... blocked                [softsvc] Module::drop finishes
 14      ... blocked                serdev port closed, unbind done   <- bad
 15      write() returns
 16    return to caller

This patch simply takes an extra active count when calling
gb_message_send. in core. It also treats both requests and response
the same, i.e. clear an active count when gb_message_sent() is
called. Earlier, this was only being done for responses.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/operation.c | 61 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/drivers/greybus/operation.c b/drivers/greybus/operation.c
index 7e12ffb2dd60..a9eada39ec79 100644
--- a/drivers/greybus/operation.c
+++ b/drivers/greybus/operation.c
@@ -37,42 +37,55 @@ static int gb_operation_response_send(struct gb_operation *operation,
  * Increment operation active count and add to connection list unless the
  * connection is going away.
  *
- * Caller holds operation reference.
+ * Caller holds operation reference and connection->lock
  */
-static int gb_operation_get_active(struct gb_operation *operation)
+static int __gb_operation_get_active(struct gb_operation *operation, int count)
+	__must_hold(&operation->connection->lock)
 {
 	struct gb_connection *connection = operation->connection;
-	unsigned long flags;
 
-	spin_lock_irqsave(&connection->lock, flags);
 	switch (connection->state) {
 	case GB_CONNECTION_STATE_ENABLED:
 		break;
 	case GB_CONNECTION_STATE_ENABLED_TX:
 		if (gb_operation_is_incoming(operation))
-			goto err_unlock;
+			return -ENOTCONN;
 		break;
 	case GB_CONNECTION_STATE_DISCONNECTING:
 		if (!gb_operation_is_core(operation))
-			goto err_unlock;
+			return -ENOTCONN;
 		break;
 	default:
-		goto err_unlock;
+		return -ENOTCONN;
 	}
 
-	if (operation->active++ == 0)
+	if (operation->active == 0)
 		list_add_tail(&operation->links, &connection->operations);
 
-	trace_gb_operation_get_active(operation);
+	operation->active += count;
 
-	spin_unlock_irqrestore(&connection->lock, flags);
+	trace_gb_operation_get_active(operation);
 
 	return 0;
+}
+
+/*
+ * Increment operation active count and add to connection list unless the
+ * connection is going away.
+ *
+ * Caller holds operation reference.
+ */
+static int gb_operation_get_active(struct gb_operation *operation)
+{
+	struct gb_connection *connection = operation->connection;
+	unsigned long flags;
+	int ret;
 
-err_unlock:
+	spin_lock_irqsave(&connection->lock, flags);
+	ret = __gb_operation_get_active(operation, 1);
 	spin_unlock_irqrestore(&connection->lock, flags);
 
-	return -ENOTCONN;
+	return ret;
 }
 
 /* Caller holds operation reference. */
@@ -726,6 +739,7 @@ int gb_operation_request_send(struct gb_operation *operation,
 	struct gb_connection *connection = operation->connection;
 	struct gb_operation_msg_hdr *header;
 	unsigned int cycle;
+	unsigned long flags;
 	int ret;
 
 	if (gb_connection_is_offloaded(connection))
@@ -758,11 +772,17 @@ int gb_operation_request_send(struct gb_operation *operation,
 	gb_operation_result_set(operation, -EINPROGRESS);
 
 	/*
-	 * Get an extra reference on the operation. It'll be dropped when the
-	 * operation completes.
+	 * Take two references and active counts. One is dropped when the
+	 * operation completes, the other when the host driver is done with the
+	 * request, so that cancelling the operation waits for both. Take both
+	 * counts under one lock, so the operation can't be cancelled in between.
 	 */
 	gb_operation_get(operation);
-	ret = gb_operation_get_active(operation);
+	gb_operation_get(operation);
+
+	spin_lock_irqsave(&connection->lock, flags);
+	ret = __gb_operation_get_active(operation, 2);
+	spin_unlock_irqrestore(&connection->lock, flags);
 	if (ret)
 		goto err_put;
 
@@ -779,8 +799,10 @@ int gb_operation_request_send(struct gb_operation *operation,
 
 err_put_active:
 	gb_operation_put_active(operation);
+	gb_operation_put_active(operation);
 err_put:
 	gb_operation_put(operation);
+	gb_operation_put(operation);
 
 	return ret;
 }
@@ -880,6 +902,9 @@ void greybus_message_sent(struct gb_host_device *hd,
 	 * reference to the operation.  If an error occurred, report
 	 * it.
 	 *
+	 * The host driver is done with the message, so drop the reference and
+	 * active count taken when it was sent. If a response failed, report it.
+	 *
 	 * For requests, if there's no error and the operation in not
 	 * unidirectional, there's nothing more to do until the response
 	 * arrives. If an error occurred attempting to send it, or if the
@@ -892,15 +917,15 @@ void greybus_message_sent(struct gb_host_device *hd,
 				"%s: error sending response 0x%02x: %d\n",
 				connection->name, operation->type, status);
 		}
-
-		gb_operation_put_active(operation);
-		gb_operation_put(operation);
 	} else if (status || gb_operation_is_unidirectional(operation)) {
 		if (gb_operation_result_set(operation, status)) {
 			queue_work(gb_operation_completion_wq,
 				   &operation->work);
 		}
 	}
+
+	gb_operation_put_active(operation);
+	gb_operation_put(operation);
 }
 EXPORT_SYMBOL_GPL(greybus_message_sent);
 

-- 
2.56.1

