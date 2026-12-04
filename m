Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380357;
	b=uJbxVeo5DsOWqLw45sYai3LmCKzqbfq19NQCQislLvJ9BhPaDYCtP7MkwnIUXjDxZzQG
	 kDF8sSN176A3YQee30Q2m6BduIvFNeeXLbesa8lAmmucxYLpUUw5kweyuwoSH8nFbwKcj
	 pvcQ2UH5fgJu525/MNJlTsl1ACa/YFKXkHnxmC5jPKkJr8Reydwvhn1Dmsarf991kVyG2
	 9eWYAviNdEzhzdr6BrxB9A8Dqxvm8t7lrcC9c/i6BEmtEUX1hpvf3rOXY4ulhsiWwxInY
	 PVIhEsdweJ1z1g9fBi13L4GUtnpwICDFdS8a1Yr1D2j4OlwGxdia77dCxR5u8yCNFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
	b=jAm+H2uXTL8iJyMIQ5t5jYK0uapgeetmmqDB2SOl+VmMqr6K5lrklnGkaV3ldBTP+ydi
	 ngCZfHiOtTa98bD7Vzi/5OgeRiGWuiFR8TuHZblLSFV/2W+PvHH0gU9Wc0VFYVbUxQ4M+
	 zS0+5x5J7+czJIh/aEUCx4cHKNPAHvS4FddEqVn/BsNbsf4tPidUtezPg+qKMU2PCiUmJ
	 nH/sUhyXqqVH0FP83Jd/ypYBs5xGP7teag8lBlDRGPr4Xq+SKthTiwtkrIIpxsGUjfiFY
	 puRmjE4rnQXcnn0r3oX/fUF6vXDxGvS6E77drpKsdQpnCir0KbRrzmouHZOa0fT53lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sc786VgR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B38606A32F
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sc786VgR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso950157eec.0
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 02:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380356; x=1796985156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
        b=sc786VgReqyhcQEIDUF5Q8hSdmptQE6phy5NSMZwAVAoEPG7+0Rc+2y6QYv6+oouZm
         ogA38ofj+wlAp3aIPVUZFONHkX+NrlsmbwBDGIddwG/2ViuGv+BmPgxFs5nY42F3vAfm
         Qp9KPo0Pu//b+IW5JrVb/dSnWrjxSuRjrvoscOwBRm9U6UPjrQ8QmAdbFdpo9s+nYiZr
         bS7+PnHbPyl7nPjYvKkrF6mfvNsL4lbCebmS6EpPrG0fcHstdnghWkSAjGjfHfHQFmF1
         6uC4njTEXoT3EffRGHjVPGTpECDXlFcZ39AeFG1UJsvwIyfHXvMr4RxmYyvYzLDAh+Zs
         qZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380356; x=1796985156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
        b=FOZiOtZlCPlyrLoE7TGNVVcpYeo1OzArDcMfmdJqr/CItvaJFveVUkdijLdmU3wxHd
         1/zFOjADZMUIQNDRTv7DKumum0vVx2kiROYkHHh5UwN4J31ollnEzn7kYpFl6JoAzfYe
         8VKMad8SAY5AkJTrEUl8XkEv/JpNW+T9xpDloZ19lZRX2hokwB8FLPd8uSughyDRSwdW
         izIVjEFrNEy1wVSenEM7noBH/sE5vJgMWxMgNF61YF9xQ6QZ2l18ZfMs12GsR3I1mPeI
         o/F1AN9lpRiKxAXtnpy1v4glmGNqGyradOjj6v9bUIpcE1BiA7GDRGcTfB+uh4xS6Rap
         /r5A==
X-Forwarded-Encrypted: i=1; AL+hErFa8r6ms7fHJ7QofKBOkvswNhAygWEMUcf83QPUb5wspmjA0a4iYd7wAUQ53e0ub0q8NhOUr5CQCeLq5bUTQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9eMFhXJRM4u1KL4J+KiPCxXdaLBrigAd3SH1K3KpG1x7K9dczr
	5NrzuSynJa/qgincfQXqMEIuNbo4LyGAnE6qflewZ0/Z9ZihwnoJDneKScgZ9XE1rA==
X-Gm-Gg: AZFdTZfOhw78+eiZ2kso7AkGSPvFVklhePuu5EylUwbImwfNs0jDwpspnUyGKjpOumn
	ZKeFEnJCOR0Ia+pPXPiFnOtH+SqiABnB7b8rz6TwXuGYZ7rOt6Pu/pSq7PnieyIIRPsoz3qPKLV
	y9shtNp90rs0nd2nFw1HO+ZpvuShPH1S4tHZhxdiPDkRIBz89hsBZa6CfjYXXh8IpnQawxt8A8T
	KZ4/3gY+vjooqh2ntxyr9jfdbQ/XCV86I8sQ5VmDg+6st3H+sbt8Q5m/1TfUFJfn5vRZ8E0/L5E
	UT4W/I26lB1NgmWe1wczuqqsoIu6xIlTveBt2lbT922vQlqK/3mbGM+uFrt3qVA3b8DTjiJ1PIF
	IxvwO8MMCvEhFctyPg0dKuDFugjwpfkYjJQ40Y/EZobOrXZxoY15w+gJCVe8BE5oe9fuGaVJ4Xb
	QUIU+FB5kEMiaqMynJ6YGV81nsTW/v5dCrNCcDCjghTYdR8TKuFNk24IoICVOQGMSD53sFtvts7
	whdKPJpyg+RBj068ptJfvh62rzbOpKMqdVsO53yP4yqpin5y7ZLjA8bO3TVNGA7RMpPoSVuSOdX
	CaEtV070O45ajGtp1BCi34HtM7hRsT89n41IsVY/qQ==
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr403054eec.17.1796380355647;
        Fri, 04 Dec 2026 02:32:35 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:32:35 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:53 +0530
Subject: [PATCH v6 8/9] dt-bindings: beagle: Add BeagleConnect Freedom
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
Message-Id: <20261204-gb-uart-transport-v6-8-668b333ae71d@beagleboard.org>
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
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2828; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=Kz2HYty/9iD1vT4+YgvPrRWJHh3KHegwDXGgK59lkO8=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZih1CieeIlL4RhZOZNHuFbK7n2y7csoKH2Z
 F8ZLJBGzeCJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYgAKCRAFzvXHieVa
 dOUMEADRVFTxp4G3z649sUg3xsUxlFs7IX2mVlywa4V6wGNRL7QAQO/7mHZltOBsEyacAS2+Gdi
 TrFwLZo0kphSxI/pKeydmlcC1OXx3TCmv4PRbN0yGYYXuDUhnAfP8iP2f8cdv43eV6fu+W8/kLs
 1rzw9DOuRF9VsIjEF4AU/VrUAVRseMxGQOsHiKdaXbVWvMGXJxFc0bJFgMbdim2oV8WzA+TwUI2
 ILEjdydHJAuiUVuLawvFEfWKefo3RBcArW7twFLq47Y0CAtfEGtLoPwkOPA82x6PwI4kX/kuV3s
 oWzBElrmcgIWDRDAJ/BkBTKk+YrIj4zYCUF0FJQRrwZiBT4vg4qlEArEumSWnZtqjj2pw28obDe
 5LIjRkcxEtqM5ZJc/MGW4/NTgYPUlEuDQWGp4AldCDh4C+zp+bOorjfXatr5pQJ4/tzzzfGwdCo
 CdusfDWlOs6/DGu5MtzpZmOBSG0b6UDiigSidoCSryW7IxQqnh/6Qhbxw0Lt4fTg1bJiTNlmQXo
 fNJav4tIyan5G/BcFrRnLWiTnMMxbFUBdEggH1l+2RPUeWp/7wted81bzFOYUObS/DQ3odwJS05
 QEMhz/XZ2TWjxPUfFTXner/hsKodJ7g9sdkrJE+H/ANPeIexfCQORSX+wCnRd65Vf1Ob8HaCjDe
 Mr75lqxEZ63A6Jg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

Add devicetree bindings for the BeagleBoard.org BeagleConnect Freedom,
a wireless-enabled board based on the TI CC1352P7. The board exposes an
MCU that can be attached to a host over USB, UART, SPI or I2C, and is
described as a child node of the corresponding bus.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 .../beagle/beagle,beagleconnect-freedom.yaml       | 62 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
new file mode 100644
index 000000000000..81dfdace33e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/beagle/beagle,beagleconnect-freedom.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: BeagleBoard.org BeagleConnect Freedom
+
+description:
+  The BeagleBoard.org BeagleConnect Freedom board connected over USB, UART, SPI or I2C.
+
+maintainers:
+  - Ayush Singh <ayush@beagleboard.org>
+
+properties:
+  compatible:
+    const: beagle,beagleconnect-freedom
+
+  reg:
+    maxItems: 1
+
+  vbat-supply: true
+
+required:
+  - compatible
+
+allOf:
+  - if:
+      required:
+        - reg
+    then:
+      $ref: /schemas/spi/spi-peripheral-props.yaml#
+    else:
+      $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+      properties:
+        current-speed:
+          default: 115200
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+      mcu {
+        compatible = "beagle,beagleconnect-freedom";
+        vbat-supply = <&vbat>;
+      };
+    };
+
+  - |
+    spi {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      mcu@0 {
+        compatible = "beagle,beagleconnect-freedom";
+        reg = <0>;
+        spi-max-frequency = <1000000>;
+        vbat-supply = <&vbat>;
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a5399350a59e..9e6ae43ee311 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11696,6 +11696,12 @@ L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
 S:	Maintained
 F:	drivers/greybus/gb_softsvc.rs
 
+GREYBUS UART NODE DRIVERS
+M:	Ayush Singh <ayush@beagleboard.org>
+L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
+
 GREYBUS SUBSYSTEM
 M:	Johan Hovold <johan@kernel.org>
 M:	Alex Elder <elder@kernel.org>

-- 
2.56.1

