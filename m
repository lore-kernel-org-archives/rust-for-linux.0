Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746533;
	b=tAJxBpuZHE6nXXU4b01KSKkVuagQiPsOudbnDfw3BfVc3n6XVkUhy6Ridf1GctTiVz8F
	 phSbc01ThB8Qp7tdYzS8kIBjs5lr6UVTknvaOqTuRV+gdUYDdIscRQuHAmaLlyw4+nFFg
	 ycXLdeVkkmYW7X0oHXFdcIOOgCdpovBmgXqSx4oOHWZuCBWvv4AKJZz/dw0LTPxXhq+CK
	 TJN9dEvvCaWRwwQrWQ+rAyLxL4xaKjA38VkJs5VPNXA3cnnSj6eSvNqKXcwenKuhfvw5U
	 JCMfPvLDpxt8TwPBYuXtqHWhexxDDrNBvZ1nkgXanvdE++UY6yRsKTYY8u1fq2K77zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
	b=NmRiFF7nAYCNkB27Hv1B81hRzz0n9c55syBB/dVUyhSGA/rMmmsJCaWlpEC9D9xcv8F9
	 ad+Hgy/7TRkFVDx/ucaOvn3XgfQeBF4w5q9X63jbYH5wY0Mm6C1PobxiqkUyEIgaUjsMA
	 wABHBQ4BcXXwt5lwBrr96q4aQHlBgO2smKKjETw51h/1pDbSz3LdDPD6TTBoBRV4Kz+zN
	 PLO5PgBme+DV/lyQboakubQFw277ptE8ebWWATm+QWxalqVIfj9C+Gc2SPhCeIF1J2fM4
	 HW8YH24q+BYEwG2+LHHdbSsWVtZeGNAsDmu+dRJsHZaSRW4TqbALFSNTjevg6iTqEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSK1s921;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA75606A336
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA75606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSK1s921
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso803273c88.1
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 08:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746532; x=1797351332; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
        b=nSK1s921KlsB3zsBJ5mM/7rGZwM50CIyKsHNwLJL1Vh0U3OZsKukVKS83zuJ04DQf9
         xVJrn1fAonKZv9BhL9jH6h36K26nN9CKY1fC8FNhBMN7l+N/XZsY8ZL7QmH8gqwq/qUt
         +eQvKiqCvq38Cyh+FoAXmvKbvNZF5UAreUQ/lQL6scCzjKYl/1wx2UDU1KR9VETWyRk8
         CMen7ftSYdKgOxQM36o2YO0GklrsAW7Ksx9azknPjkk9vhQUrQDVhi2m97IqTHeMdBrw
         xKwD/A23YfNoyyGqeMMzWPvtcG7Ufjk4FwqJRev4FlB8U/UokbtyYprMmLdNPDCUsG2h
         4cRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746532; x=1797351332;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
        b=uEvUBj2rAADN8bSHrvk0KxST28JHU0Nzzcg+ZM+4xJs+/XIX3ZauloTAPE/+vD67/y
         BwW4mutrhcmyDd+RaUXDe1eLBop2p4im0My1Vy89tqctDLh/FnS7T8rSScmUjqX6oqcL
         bhCo1wNhaMMCr4dT4aBwcBkzoWF/HYzmt5J/et4St/vczeCQJi7nijK/+3MuGY22vNE/
         JMd/RWYl3MNzzvNPHXmy1m2hsO8yLpr+2C+r68H2jpwF/HUeE2ktxLibUTEwZF7MghgH
         x34i60LnkCozuZYiO0HKRSe3xcOPKwj1/EanKhEFJmJpXO1QbXgJNzgLJPMjBC27rFRo
         y0nQ==
X-Forwarded-Encrypted: i=1; AL+hErEdleEcaB7AodKCg5jfYzWHHVwTLE7LSosgPnwkMGjMHjocgOwNhhX4Gej2WECci6+d0z3ufyB5qerQj7Dz6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/I+ESiPRPnBB6PXbsJktdLlGrcf/wIeT8dxq13jn8STRkZmC4z
	Vb9JPYSrgXQilrCvCLcxAYUy5BFm7jbbn0XBsAJjVf2MU+Nw3XFgips=
X-Gm-Gg: AZFdTZeX7o02qAEDWffJey9QVRzjq4wVa2Jm7le9cUVZiUOv3o4KZ0OXG4Z9jIKI5Uw
	RVhSsAQifXD5A9r00jS339rqu9Pa4mek54t3GWqmIacg5QmwUnLJ6D2JmiREtMa+/QO5g/GtUR5
	zVuhnHnw4hWaiJJLzrd+e8s5z4CNScnMrW+KKgLk8jZKmTQN1213L2PR7HdOQGqYuA22dy0E83H
	A9iZXu9UgaR0fTCAr3IXyeFGHw7UPnHWiO3sYnglWmdf33alVxSrI+i8H0Nd9xFJzGViuB8dd91
	YmAWm4pVyHuULuKz1WvNqHIetE7boBkxfo8UYUDTGhLAnXerxJoT5yaiK5Q0wfpSwemsf0Easrj
	ifSJf4WOD0e9pJxb3QuChB0TVew7fpAS9AUvufCT/nABDMu6uDLNeJEjddIFtglCE4K+hwoj+Oh
	MHDH7ywKlCPdiulLqwKMkTai/bMpSvN2pozNAQp6n4jU/f8P8lI4vKJWoZTBnT9Vrp/ZHhilLFt
	mISKVnV2hVFt8WmxoPc0W62//oFwYieAqkKn8y0O1NnUKQ7tgYN8AOKRfzE0mSleligRfGCmWh2
	9lNsXrRXIbH9PdFq6u/RWfSpLkwYvivAch3Lq6xwVbJC9+bp5qcdcm6A85f3v5WIrj+KpQeDwwh
	0k6FB7R6+fIhPuqJFrvzkHY6V
X-Received: by 2002:a05:701b:231b:b0:1b2:67f9:43cb with SMTP id a92af1059eb24-1b5f3859a6cmr2655473c88.17.1796746531845;
        Tue, 08 Dec 2026 08:15:31 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43578189c88.15.2026.12.08.08.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:15:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 13:15:26 -0300
Message-Id: <DNFHHJ607RXV.155FQVKFOTYCI@gmail.com>
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, "Alice Ryhl"
 <aliceryhl@google.com>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Benno
 Lossin" <lossin@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Boqun Feng" <boqun@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Tamir Duberstein"
 <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
X-Mailer: aerc 0.20.0
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>

On Tue Dec 8, 2026 at 1:09 PM -03, Nicol=C3=A1s Antinori wrote:
> The implementation was tested with a mock module and devices an in the
> Asahi tree as well with a M3 MBP. I will reply to this message with the
> code of the mock module and the logs to keep the cover letter concise.

Tested on a Raspberry Pi b3+. Here are the logs (I added some prints in
the Drop implementation of Registration that are not present in the
series, also removed timestamps from dmesg):

$ sudo modprobe ./test_subdevices.ko
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: paren=
t probe
rust_platform_subdevice_child rust_platform_subdevice_child.3.auto: child p=
robe with Some(ChildDeviceData { _channel: 1, _endpoint: 11 })
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: child p=
robe with Some(ChildDeviceData { _channel: 2, _endpoint: 12 })
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: child p=
robe with Some(ChildDeviceData { _channel: 3, _endpoint: 13 })
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: finis=
hed parent probe

$ echo -n "rust_platform_subdevice_child.3.auto" | sudo tee /sys/bus/platfo=
rm/devices/rust_platform_subdevice_child.3.auto/driver/unbind
rust_platform_subdevice_child rust_platform_subdevice_child.3.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 1=
, _endpoint: 11 })

$ sudo rmmod test_subdevices
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: rust_=
platform_subdevice_test: parent unbind
platform rust_platform_subdevice_child.3.auto: Unregistering...
rust_kernel: Unregistered device
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: Unregis=
tering...
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 2=
, _endpoint: 12 })
rust_kernel: Unregistered device
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: Unregis=
tering...
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 3=
, _endpoint: 13 })
rust_kernel: Unregistered device
platform rust_platform_subdevice_parent.2.auto: Unregistering...
rust_kernel: Unregistered device

And the code:

use kernel::{
    device::Core,
    driver,
    platform::{self, Child, PlatformDeviceId, PlatformDeviceInfo, Registrat=
ion, Root},
    prelude::*,
};

const PARENT_DRIVER_NAME: &CStr =3D c"rust_platform_subdevice_parent";
const CHILD_DRIVER_NAME: &CStr =3D c"rust_platform_subdevice_child";

#[allow(missing_docs)]
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
#[repr(C)]
pub struct ChildDeviceData {
    pub _channel: u32,
    pub _endpoint: u8,
}

struct ChildDriver;

impl platform::Driver for ChildDriver {
    type IdInfo =3D ();
    type Data<'bound> =3D ();

    fn probe<'bound>(
        pdev: &'bound platform::Device<Core<'_>>,
        _id_info: Option<&'bound Self::IdInfo>,
    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
        // SAFETY: Registered as `ChildDeviceData` in the parent
        let data =3D unsafe { pdev.platform_data::<ChildDeviceData>() };
        dev_info!(pdev, "child probe with {data:?}\n");
        Ok(())
    }

    fn unbind<'bound>(pdev: &'bound platform::Device<Core<'_>>, _this: Pin<=
&Self::Data<'bound>>) {
        // SAFETY: Registered as `ChildDeviceData` in the parent
        let data =3D unsafe { pdev.platform_data::<ChildDeviceData>() };
        dev_info!(
            pdev,
            "rust_platform_subdevice_test: child unbind with {data:?}\n"
        );
    }
}

struct ParentDriver {
    _children: KVec<platform::Registration>,
}

impl platform::Driver for ParentDriver {
    type IdInfo =3D ();
    type Data<'bound> =3D Self;

    fn probe<'bound>(
        pdev: &'bound platform::Device<Core<'_>>,
        _id_info: Option<&'bound Self::IdInfo>,
    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
        dev_info!(pdev, "parent probe\n");
        let mut children =3D KVec::new();
        for i in 1..=3D3 {
            let data =3D ChildDeviceData {
                _channel: i,
                _endpoint: (i + 10) as u8,
            };
            let info =3D PlatformDeviceInfo::<'_, Child<'_, _>>::new(
                CHILD_DRIVER_NAME,
                PlatformDeviceId::Auto,
                pdev.as_ref(),
            )
            .set_data(&data);
            children.push(Registration::try_new_full(info)?, GFP_KERNEL)?;
        }
        dev_info!(pdev, "finished parent probe\n");
        Ok(ParentDriver {
            _children: children,
        })
    }
    fn unbind<'bound>(pdev: &'bound platform::Device<Core<'_>>, _this: Pin<=
&Self::Data<'bound>>) {
        dev_info!(pdev, "rust_platform_subdevice_test: parent unbind\n");
    }
}

struct SampleModule {
    _parent_driver: Pin<KBox<driver::Registration<platform::Adapter<ParentD=
river>>>>,
    _child_driver: Pin<KBox<driver::Registration<platform::Adapter<ChildDri=
ver>>>>,
    _parent_device: platform::Registration,
}

impl kernel::Module for SampleModule {
    fn init(module: &'static ThisModule) -> Result<Self> {
        let child_driver =3D KBox::pin_init(
            driver::Registration::<platform::Adapter<ChildDriver>>::new(CHI=
LD_DRIVER_NAME, module),
            GFP_KERNEL,
        )?;

        let parent_driver =3D KBox::pin_init(
            driver::Registration::<platform::Adapter<ParentDriver>>::new(
                PARENT_DRIVER_NAME,
                module,
            ),
            GFP_KERNEL,
        )?;

        let info =3D PlatformDeviceInfo::<'_, Root>::new(PARENT_DRIVER_NAME=
, PlatformDeviceId::Auto);
        let parent_reg =3D platform::Registration::try_new_full(info)?;

        Ok(Self {
            _parent_driver: parent_driver,
            _child_driver: child_driver,
            _parent_device: parent_reg,
        })
    }
}

module! {
    type: SampleModule,
    name: "rust_platform_subdevice_test",
    authors: ["Nicolas Antinori"],
    description: "Rust platform subdevice registration sample",
    license: "GPL",
}

